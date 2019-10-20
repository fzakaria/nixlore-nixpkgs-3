From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release-notes 19.09: removal of non-LTS kernel attrs
Date: Sun, 20 Oct 2019 10:41:24 +0000
Message-ID: <71397.rc336773136@nixpkgs.nixlore.dev>
In-Reply-To: <71397.rc336762697@nixpkgs.nixlore.dev>
References: <71397@nixpkgs.nixlore.dev> <71397.rc336762697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71397#discussion_r336773136
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -563,6 +563,15 @@
> [...]
>     </listitem>
> +   <listitem>
> +     <para>
> +       <literal>linux_5_1</literal>, <literal>linux_5_2</literal> and <literal>linux_5_3</literal> package
> +       attributes have been removed to discourage dependence on specific non-LTS kernel versions in stable
> +       NixOS releases. Please use an LTS kernel package, <literal>linux_latest</literal> or
> +       <literal>linux_testing</literal>. For more details see
> +       <link xlink:href="https://github.com/NixOS/nixpkgs/pull/70202">PR #70202</link>

I somewhat agree, even if this has the most unfiltered information about the whys (like in https://logs.nix.samueldr.com/nixos-dev/2019-10-07#1570476520-1570473549;).

It feels to me like there should be 1-2 paragraphs in the kernel section of the manual about supported kernel versions and pitfalls. But meanwhile, I'll try to see if I can come up with a short half-sentence to replace the PR link without going to deep.
