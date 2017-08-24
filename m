From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Add note about possible cause of rebase onto master failing
Date: Thu, 24 Aug 2017 15:51:46 +0000
Message-ID: <27292.rc135055159@nixpkgs.nixlore.dev>
In-Reply-To: <27292.patch.ab6c1292338a@nixpkgs.nixlore.dev>
References: <27292@nixpkgs.nixlore.dev> <27292.patch.ab6c1292338a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27292#discussion_r135055159
X-GitHub-Login: olejorgenb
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
> +  <para>To correct: <command>git rebase --onto upstream/master &lt;SHA_FIRST_COMMIT&gt; HEAD</command> (Where <command>upstream</command> is the nixpkgs remote (not your fork))</para>

Should be

    git rebase --onto upstream/master &lt;"SHA_FIRST_COMMIT^"&gt; BRANCH_NAME

I think
