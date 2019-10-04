From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs-11_x: remove
Date: Fri, 04 Oct 2019 10:44:15 +0000
Message-ID: <70256.rc331442879@nixpkgs.nixlore.dev>
In-Reply-To: <70256.rc331406420@nixpkgs.nixlore.dev>
References: <70256@nixpkgs.nixlore.dev> <70256.rc331406420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70256#discussion_r331442879
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -519,6 +519,11 @@
>         Please use the fork <literal>cawbird</literal> instead which has been adapted to the API changes and is still maintained.
>       </para>
>     </listitem>
> +   <listitem>
> +     <para>
> +      The <literal>nodejs-11_x</literal> package has been removed as it's EOLed by upstream.

No, entirely not my intention.

I just think we should deprecate on master first and then backport it to whever we want it to be. If those target branches then are an upcoming release those should receive an appropriate changelog entry.

If we would merge this now the changelog (from a master perspective) would not reflect the reality of 19.09. That is why I am saying we should update this PR to 20.03. After this has been accepted into 19.09 (by the RMs) then we should go ahead and remove the changelog entry from 20.03 since it would then no longer be true.

We could also drop the message here and only add it to the backport PR. I do not like that since we do not know ahead of time if the RMs would like this kind of change this late in the process.

That all being said. I think our RMs are very reasonable and will happily accept this even at this time.
