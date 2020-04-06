From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat: rewrite module
Date: Mon, 06 Apr 2020 03:10:37 +0000
Message-ID: <84377.c609542937@nixpkgs.nixlore.dev>
In-Reply-To: <84377@nixpkgs.nixlore.dev>
References: <84377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84377#issuecomment-609542937
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `tomcat` module is, indeed, quite limited, and arguably flawed, and rewriting it seems like a good idea. But I see multiple challenges/problems here.

1. First and foremost, existing configurations should remain working as they are, for at least one release cycle. Since the module's logic is completely replaced, probably the best way to achieve this would be to leave the existing module in place, and create a new one. (I'm not sure if this fits the establishes practices of NixOS.)
2. The old module uses tomcat's default configuration files and modifies them. The new module rebuilds the configuration files from scratch. There is a danger here that a new version of Tomcat may introduce some important contents in the default configuration file, NixOS may not notice this and use the old contents, and NixOS's tomcat instances would then lack this (presumingly important) configuration. I know that this is highly hypothetical scenario, but still it's possible, and has a potential of causing big problems.
3. Minor but important: the new module must escape XML attribute names and values. (Maybe introduce a new escaping function in `lib/strings.nix`?)
4. The location of Tomcat's stateful data shouldn't change for existing installations. (It won't be a problem if the old module is left in place, as suggested in (1).) At least, Tomcat should continue to write its logs to `/var/tomcat/log`, and store its session files in `/var/tomcat/work`.
4a. It would be good to allow specifying the location of stateful data (at least logs) via attributes. At the same time, it would to *read* these locations. (For example, I'm using something like `"${config.services.tomcat.baseDir}/logs"` to determine where the logs are, and to configure my log rotation scripts; after upgrade, I would use `config.services.tomcat.logsDir`.)
5. Minor: I don't like unconditional use of `tomcat-native`. Maybe it doesn't hurt, but I'm used to steer away from it. (It uses special kinds of connectors with unfamiliar, and possibly undesirable, properties.)
6. I'm using custom `catalinaOpts` and `commonLibs`, so I would like to see them configurable. (For completeness, `sharedLibs` and `javaOpts` should be configurable as well.)

(Also, the descriptions of `extraConfig` and `logFormat` currently refer to Apache.)

I don't have much time available, but I would like to follow the development of this module rewrite, and to help (at least by commenting/reviewing/testing).
