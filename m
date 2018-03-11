From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex: EasyAudioEncoder binary has the wrong linker
Date: Sun, 11 Mar 2018 19:30:53 +0000
Message-ID: <25502.c372142055@nixpkgs.nixlore.dev>
In-Reply-To: <25502@nixpkgs.nixlore.dev>
References: <25502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25502#issuecomment-372142055
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the codec that plex dynamically downloads just has the wrong interpreter:

```
$ patchelf --print-interpreter EasyAudioEncoder
/lib64/ld-linux-x86-64.so.2
```

I can confirm that patching it fixes the issue:

```
$ patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" EasyAudioEncoder
```

Is there a way we could patch this after plex has downloaded the codec?
