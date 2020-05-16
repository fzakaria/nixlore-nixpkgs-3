From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbox: Use python3 instead of python2
Date: Sat, 16 May 2020 09:08:53 +0000
Message-ID: <87846.c629614142@nixpkgs.nixlore.dev>
In-Reply-To: <87846@nixpkgs.nixlore.dev>
References: <87846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87846#issuecomment-629614142
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Yes, that patch does apply. But I'm still left with a `#!@PYTHON@` shebang in my installation, so the script doesn't work properly anymore.

The build log does say `Rewriting #!@PYTHON@ to #!/nix/store/2dcsn57cgaxs92ha5swihrab0g3l2h6g-python3-3.7.7`, but it doesn't actually happen.

```
$ /nix/store/py75wi3hislh1llgmillg074lr43z8as-openbox-3.6.1/libexec/openbox-xdg-autostart
bash: /nix/store/py75wi3hislh1llgmillg074lr43z8as-openbox-3.6.1/libexec/openbox-xdg-autostart: @PYTHON@: bad interpreter: No such file or directory
```

In this case we would also need to use autoconf again to make sure the file is configured correctly, but then we're still left with the problem that the renaming of the file `data/autostart/openbox-xdg-autostart` to `data/autostart/openbox-xdg-autostart.in` doesn't actually work.
