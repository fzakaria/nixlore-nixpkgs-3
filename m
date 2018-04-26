From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 14:50:15 +0000
Message-ID: <39464.rc184417806@nixpkgs.nixlore.dev>
In-Reply-To: <39464.patch.87651b32fe44@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev> <39464.patch.87651b32fe44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#discussion_r184417806
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -1005,6 +1005,13 @@ but only if the <varname>doCheck</varname> variable is enabled.</para>
>      </para></listitem>
>    </varlistentry>
> 
> +  <varlistentry>
> +    <term><varname>checkInputs</varname></term>

I have mixed feelings. It's in principle to have check-only versions of all the dependenceis, but then we are up to 24. I hope the idea for more structural dependency passing (I think it was @7c6f434c's) to avoid the combinatorial explosion in names pans out.
