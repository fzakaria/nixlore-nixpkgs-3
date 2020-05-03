From: "setzer22" <setzer22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unity-editor from unity3d cannot find libnss3.so
Date: Sun, 03 May 2020 10:33:49 +0000
Message-ID: <86639.c623088872@nixpkgs.nixlore.dev>
In-Reply-To: <86639@nixpkgs.nixlore.dev>
References: <86639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86639#issuecomment-623088872
X-GitHub-Login: setzer22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought an strace might also be relevant in this case: https://pastebin.com/D5Fuyyxf

In particular, by looking at this, it seems the nss package path in the nix store is being checked, but only when the loader is looking for other files. When it actually tries to find libnss3.so, it only checks the two following locations:

- `/nix/store/8wv3wak51bjb3bmws76jrnbxsmfl5hl0-unity-editor-2018.3.0xf2/opt/Unity/Editor/libnss3.so`
- `/nix/store/bwzra330vib0ik4d3l8rq6gp6y2ah1fr-glibc-2.30/lib/libnss3.so`

Also maybe relevant: I was able to run the editor with `steam-run unity-editor`, but it crashed not long after when I tried to open a file picker dialog.
