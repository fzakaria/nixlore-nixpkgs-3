From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ant: missing dependency on JRE, needed at runtime
Date: Tue, 16 Sep 2014 02:34:47 +0000
Message-ID: <4105.c55687639@nixpkgs.nixlore.dev>
In-Reply-To: <4105@nixpkgs.nixlore.dev>
References: <4105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4105#issuecomment-55687639
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, @edolstra gives rationale here: https://github.com/NixOS/nixpkgs/commit/54d172141435d61813666ccb6dbfe8a58a9ce896.

> Also, Ant no longer has a build-time dependency on a particular JDK.
> It finds the JDK via $JAVA_HOME or $PATH (by looking up javac).  This
> way, we don't need to have separate packages like apacheAntOpenJDK and
> apacheAntOracleJDK.  It also seems reasonable: after all, installing
> GNU Make doesn't give you a C compiler either.  It does mean that
> instead of
> 
>  `buildInputs = [ ant ];`
> 
> you now need to write something like
> 
>  `buildInputs = [ ant jdk ];`

I'm not sure I buy the rationale, but however it depends on the java runtime, it doesn't work on Mac OS :smile:
