From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv silently ignore the mime files of packages
Date: Sun, 21 Feb 2016 05:46:20 +0000
Message-ID: <13134.c186749616@nixpkgs.nixlore.dev>
In-Reply-To: <13134@nixpkgs.nixlore.dev>
References: <13134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13134#issuecomment-186749616
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For buildEnv,
commit 99e825a ignore mime databases from packages, and add a hook to build them.
commit 3c82466 remove the hook and suggest to do it in `postBuild`.

Hi @a1russell, for now I think you can update the mime database manually, like:

```
    x = buildEnv {
      name = "a";
      paths = [ keepassx shared_mime_info ];
      postBuild = ''
        $out/bin/update-mime-database $out/share/mime
      '';
    };


```
