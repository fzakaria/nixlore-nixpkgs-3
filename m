From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/polkit: remove root from adminIdentities
Date: Mon, 09 Dec 2019 18:11:40 +0000
Message-ID: <75343.rc355602201@nixpkgs.nixlore.dev>
In-Reply-To: <75343.patch.efc1c027ad6f@nixpkgs.nixlore.dev>
References: <75343@nixpkgs.nixlore.dev> <75343.patch.efc1c027ad6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75343#discussion_r355602201
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -225,6 +225,13 @@
>       The fourStore and fourStoreEndpoint modules have been removed.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     Polkit no longer has the user of uid 0 (root) as an admin identity.
> +     We now follow the upstream default of only having every member of the wheel
> +     group admin privileged. Before it was root and members of wheel.

The only thing I'd add here is the user-observable benefit, like

> The positive outcome of this is that `pkexec` GUI popups or terminal prompts will no longer require the user to choose between two essentially equivalent choices (whether to perform the action as themselves with `wheel` permissions, or as the `root` user).
