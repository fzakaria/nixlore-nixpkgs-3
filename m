From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding railcar container module
Date: Tue, 05 Mar 2019 10:36:18 +0000
Message-ID: <56411.rc262438800@nixpkgs.nixlore.dev>
In-Reply-To: <56411.patch.841387671e50@nixpkgs.nixlore.dev>
References: <56411@nixpkgs.nixlore.dev> <56411.patch.841387671e50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56411#discussion_r262438800
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/ocitools.xml b/doc/functions/ocitools.xml
> @@ -0,0 +1,101 @@
> [...]
> +      inside the container. Their outputs will be merged into a single
> +      derivation in the <varname>PATH</varname>.
> +     </para>
> +    </callout>
> +    <callout arearefs='ex-ociTools-buildContainer-4'>
> +     <para>
> +      <varname>os</varname> can be used to change the OS string for a
> +      container. By default it is <literal>linux</literal> and can be omitted.

```
<varname>os</varname>: sets the OS string for a container. The default value is <literal>linux</literal>.
```
It is not clear yet to me, when I would change this value and how it can run on the result on my operating system (i.e. I have `linux` and set this to `macOS`).
Also given that this function introduces linux specific filesystems, is it realistic to support anything beyond Linux for the time beeing?
