From: "cessationoftime" <cessationoftime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logstash: wrapProgram to provide jre at runtime
Date: Sun, 02 Oct 2016 01:37:45 +0000
Message-ID: <19096.c250948320@nixpkgs.nixlore.dev>
In-Reply-To: <19096@nixpkgs.nixlore.dev>
References: <19096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19096#issuecomment-250948320
X-GitHub-Login: cessationoftime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 In d2590d9 you missed my updated change which prevents the plugin executable (deprecated) from overwriting the logstash-plugin executable (its replacement) and also wrapping the logstash-plugin executable so it can find the JRE.  With those changes it is possible to use logstash-plugin to list installed plugins.

```
  installPhase = ''
      mkdir -p $out
      cp -r {Gemfile*,vendor,lib,bin} $out
 -    mv $out/bin/plugin $out/bin/logstash-plugin
 +    wrapProgram $out/bin/logstash \
 +       --set JAVA_HOME "${jre}"
 +     
 +    wrapProgram $out/bin/rspec \
 +       --set JAVA_HOME "${jre}"
 +  
 +    wrapProgram $out/bin/logstash-plugin \
 +       --set JAVA_HOME "${jre}"
    '';
```
