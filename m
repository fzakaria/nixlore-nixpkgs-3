From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding railcar container module
Date: Tue, 05 Mar 2019 10:42:46 +0000
Message-ID: <56411.rc262441235@nixpkgs.nixlore.dev>
In-Reply-To: <56411.rc262439048@nixpkgs.nixlore.dev>
References: <56411@nixpkgs.nixlore.dev> <56411.rc262439048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56411#discussion_r262441235
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/ocitools.xml b/doc/functions/ocitools.xml
> @@ -0,0 +1,101 @@
> [...]
> +      container. By default it is <literal>linux</literal> and can be omitted.
> +     </para>
> +    </callout>
> +    <callout arearefs='ex-ociTools-buildContainer-5'>
> +     <para>
> +      <varname>arch</varname> can be used to change the computer architecture
> +      string for a container. By default it's <literal>x86_64</literal> and can
> +      be omitted.

Same question as for the `os` attribute. How would one use a foreign different architecture
and should not the packages then also come from the same architecture? 
I would rather default to the OS/arch of the `hostPlatform` to implement proper cross-compiled OCI images instead of letting the user to choose one.
