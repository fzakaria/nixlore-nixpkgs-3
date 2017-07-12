From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Add note about possible cause of rebase onto master failing
Date: Wed, 12 Jul 2017 22:36:27 +0000
Message-ID: <27292.rc127090031@nixpkgs.nixlore.dev>
In-Reply-To: <27292.patch.ab6c1292338a@nixpkgs.nixlore.dev>
References: <27292@nixpkgs.nixlore.dev> <27292.patch.ab6c1292338a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27292#discussion_r127090031
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/submitting-changes.xml b/doc/submitting-changes.xml
> @@ -179,6 +179,10 @@ Additional information.
> 
>  <listitem>
>  <para>Rebase you branch against current <command>master</command>.</para>
> +<note>
> +  <para>If the rebase fails it might be because the commit from <command>nixos-version</command> happened to be cherry-picked (not an ancestor of master). This is usually mentioned in the commit message.</para>
> +  <para>A simple fix is to extract the commits (<command>git format-patch SHA_FIRST_COMMIT..HEAD --stdout > temp-changes</command>), recreate the branch from master, and replay the commits (<command>git am temp-changes</command>)</para>
> +</note>

The following might be easier:
```
git rebase --onto upstream/master <SHA_FIRST_COMMIT> HEAD
```
where `upstream` is the nixpkgs remote (not your fork)
