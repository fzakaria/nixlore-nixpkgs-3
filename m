From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] responder: write capture logs to a writable path
Date: Thu, 31 Dec 2026 01:48:38 +0000
Message-ID: <565566.c8241041274@nixpkgs.nixlore.dev>
In-Reply-To: <565566@nixpkgs.nixlore.dev>
References: <565566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565566#issuecomment-8241041274
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review-gha` failed unfortunately, I built it both on `x86_64-linux` and `aarch64-linux` but only tested on `aarch64-linux`

running as root with `-I enu1i1` gives me the following in `/tmp/Responder/Responder-Session.log`:

```
12/31/2026 02:46:29 AM - Responder Started: ['/nix/store/1vq9j0g7n8ynxfnnrs8dyh11mqpz2zcl-responder-3.2.2.0/share/Responder/Responder.py', '-I', 'enu1i1']
12/31/2026 02:46:29 AM - [*] 
12/31/2026 02:46:29 AM - [*] 
12/31/2026 02:46:29 AM - [*] 
12/31/2026 02:46:29 AM - [!] Could not load /nix/store/1vq9j0g7n8ynxfnnrs8dyh11mqpz2zcl-responder-3.2.2.0/share/Responder/certs/responder.crt and /nix/store/1vq9j0g7n8ynxfnnrs8dyh11mqpz2zcl-responder-3.2.2.0/share/Responder/certs/responder.key: [Errno 2] No such file or directory: '/nix/store/1vq9j0g7n8ynxfnnrs8dyh11mqpz2zcl-responder-3.2.2.0/share/Responder/certs/responder.crt'
```

this looks to be an issue with the package to me but I'm not familiar with it at all so I'd appreciate a correction / some guidance on how to test this if I'm wrong
