From: "JeffreyBenjaminBrown" <JeffreyBenjaminBrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP]: NixOS: (Jack / Pro) Audio Infrastructure
Date: Sun, 17 Apr 2022 03:21:25 +0000
Message-ID: <71283.c1100794857@nixpkgs.nixlore.dev>
In-Reply-To: <71283@nixpkgs.nixlore.dev>
References: <71283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71283#issuecomment-1100794857
X-GitHub-Login: JeffreyBenjaminBrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there instructions?

I don't believe there are. I can record what I know, such as it is.

# Install dependencies

Most of what you'll need is already packaged for NixOS, including SuperCollider. But `sc3-plugins` is not. @lilyinstarlight submitted a [dope-looking PR request to nixpkgs](https://github.com/NixOS/nixpkgs/pull/147011) that builds SC and sc3-plugins such that both are aware of the other. I don't understand it.

I wrote a [much more simple-minded sc3-plugins derivation](https://github.com/JeffreyBenjaminBrown/nixos-experiments/tree/6b4dff0daddd51ec4e901f9cc97a773b6002320f/custom-packages/sc3-plugins), which I can no longer build. If you use it, you'll then need to populate (and maybe first create) your local SuperCollider extensions folder so that SuperCollider knows about the plugins.

When I did that it looked like this:
```
jeff@jbb-dell:Extensions$ pwd
/home/jeff/.local/share/SuperCollider/Extensions

jeff@jbb-dell:Extensions$ ls -l
builtin-plugins -> /nix/store/63zqdlvglxyadh7d4njrd2dbm19swfkj-supercollider-3.12.1/lib/SuperCollider
sc3-plugins     -> /nix/store/jfpar7cfahcc2464q3fs37pf5lmdk63n-sc3-plugins/share/SuperCollider/Extensions/SC3plugins
sc3-plugins-so  -> /nix/store/jfpar7cfahcc2464q3fs37pf5lmdk63n-sc3-plugins/lib/SuperCollider/plugins
```

The first 44 characters of those targets might be different on your system. If you have multiple, say, SuperCollider installations, you can use `which` and then `ls -l` to figure out which path to use.

And whenever you launch SC, you'll have to start the SC server in an extensions-aware manner:

## If starting SC from the command line, then specify where to fetch extensions with the -U option.
  Here's what I'm doing lately:
```
  export SC_JACK_DEFAULT_INPUTS="system"
  export SC_JACK_DEFAULT_OUTPUTS="system"
  scsynth -u 57110 \
          -m 1000000 \
          -U /home/jeff/.local/share/SuperCollider/Extensions/
  # The -m option allocates (roughly?) 1GB of memory for it.
```

## If starting from SCIDE, specify `ugenPluginsPath`
```
  // Execute these in serial.
  s.options.ugenPluginsPath = "/home/jeff/.local/share/SuperCollider/Extensions/"
  s.boot;
```

# launch Tidal

I didn't "install" Tidal per se; I just cloned the code and used it. Here's how I do that:

First, in SCIDE, run `~/.local/share/SuperCollider/downloaded-quarks/SuperDirt/superdirt_startup.scd`, after inserting a line something like `s.options.ugenPluginsPath = "/home/jeff/.local/share/SuperCollider/Extensions/"` as described above.

Then launch a shell in Emacs. From that shell, do something like this:
```
cd ~/tidal # or wherever you cloned Tidal
cabal repl # This launches GHCI within the shell that's within Emacs.
:s BootTidal.hs # This is executed within GHCI, which is itself in the shell, which is running in Emacs.
```

That's enough for a useable Tidal. But the icing on the cake is being able to evaluate code in Emacs without jumping to the shell buffer. To do that, define these functions in Emacs:
```
;; source:
;; https://emacs.stackexchange.com/a/37889
(defun mark-receiver-buffer ()
   (interactive)
   (setq my-target (buffer-name)))

(defun send-highlighted-region-to-receiver-buffer (beg end)
  (interactive "r")
  (process-send-region my-target beg end)
  (process-send-string my-target "\n"))
```

Then go to the shell buffer that's runnign ghci, and mark it as the receiving buffer.

Once that's done, you can highlight text in any buffer (it doesn't have to end in `.tidal` or even be in `haskell-mode`) and send it to the shell buffer with `send-highlighted-region-to-receiver-buffer`.
