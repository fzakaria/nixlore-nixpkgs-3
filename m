From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Add note about possible cause of rebase onto master failing
Date: Fri, 14 Jul 2017 11:49:51 +0000
Message-ID: <27292.rc127440238@nixpkgs.nixlore.dev>
In-Reply-To: <27292.rc127090031@nixpkgs.nixlore.dev>
References: <27292@nixpkgs.nixlore.dev> <27292.rc127090031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27292#discussion_r127440238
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
> +  <para>A simple fix is to extract the commits (<command>git format-patch SHA_FIRST_COMMIT..HEAD --stdout > temp-changes</command>), recreate the branch from master, and replay the commits (<command>git am temp-changes</command>)</para>
> +</note>

Ah, yeah that's much easier. (and goes to show how much git I'm not familiar with :)) 

(force pushed fix)
