From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java program: Init.
Date: Sat, 05 Mar 2016 14:21:40 +0000
Message-ID: <13661.c192657560@nixpkgs.nixlore.dev>
In-Reply-To: <13661@nixpkgs.nixlore.dev>
References: <13661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13661#issuecomment-192657560
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very well, I'm all for making stuff accessible. If you would just change the mkEnableOption description to a multi line string with something along the lines of:
```
''
Java
<note>
<para>This is equivalent to the configuration:</para>
<programlisting>
  environment.variables.JAVA_HOME="${pkgs.jdk.home};"
  environment.systemPackages = [ pkgs.jdk ];
</programlisting>
</note>
'';
```
Then I'm satisfied.
