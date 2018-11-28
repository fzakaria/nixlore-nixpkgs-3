From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-shell: 8.3.3->8.4.1, fix hardcoded paths
Date: Wed, 28 Nov 2018 19:49:32 +0000
Message-ID: <49385.rc237235823@nixpkgs.nixlore.dev>
In-Reply-To: <49385.patch.3caeeabb1484@nixpkgs.nixlore.dev>
References: <49385@nixpkgs.nixlore.dev> <49385.patch.3caeeabb1484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49385#discussion_r237235823
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
> @@ -241,8 +241,22 @@
> [...]
> +   <para>
> +     GitLab Shell previously used the nix store paths for the
> +     <literal>gitlab-shell</literal> command in its
> +     <literal>authorized_keys</literal> file, which might stop working after
> +     garbage collection. To circumvent that, we regenerated that file on each
> +     startup.  As <literal>gitlab-shell</literal> has now been changed to use
> +     <literal>/var/run/current-system/sw/bin/gitlab-shell</literal>, this is
> +     not necesary anymore, but there might be leftover lines with a nix store

```suggestion
     not necessary anymore, but there might be leftover lines with a nix store
```
