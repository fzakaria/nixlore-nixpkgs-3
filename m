From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keycloak: init 9.0.0
Date: Wed, 26 Feb 2020 08:09:42 +0000
Message-ID: <80897.c591294102@nixpkgs.nixlore.dev>
In-Reply-To: <80897@nixpkgs.nixlore.dev>
References: <80897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80897#issuecomment-591294102
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was about to merge this but noticed that the `bin` directory contains a bunch of shell scripts and also a bunch of non-executables:
> 
> ```
> $ ls result/bin/
> add-user.bat           federation-sssd-setup.sh       migrate-standalone-ha.cli
> add-user-keycloak.bat  jboss-cli.bat                  product.conf
> add-user-keycloak.sh   jboss-cli-logging.properties   standalone.bat
> add-user.properties    jboss-cli.ps1                  standalone.conf
> add-user.ps1           jboss-cli.sh                   standalone.conf.bat
> add-user.sh            jboss-cli.xml                  standalone.conf.ps1
> appclient.sh           jconsole.bat                   standalone.ps1
> client                 jconsole.ps1                   standalone.sh
> common.bat             jconsole.sh                    vault.bat
> common.ps1             jdr.bat                        vault.ps1
> common.sh              jdr.ps1                        vault.sh
> domain.bat             jdr.sh                         wildfly-elytron-tool.jar
> domain.conf            kcadm.bat                      wsconsume.bat
> domain.conf.bat        kcadm.sh                       wsconsume.ps1
> domain.conf.ps1        kcreg.bat                      wsconsume.sh
> domain.ps1             kcreg.sh                       wsprovide.bat
> domain.sh              launcher.jar                   wsprovide.ps1
> elytron-tool.bat       migrate-domain-clustered.cli   wsprovide.sh
> elytron-tool.ps1       migrate-domain-standalone.cli
> elytron-tool.sh        migrate-standalone.cli
> ```
> 
> I think at the very least, the `ps1` and `bat` files should be removed. Also most of the `sh` files seem to require `java` so I guess those also should be wrapped?

Good catch. I've removed `*.{bat,ps1}`, but need to do some more investigation regarding which `*.sh` files need a wrapped path- wrapping them all breaks `bin/standalone.sh` in some way.

I presumed imitating the official keycloak docker image wouldn't lead me astray, but the docker doesn't seem all that optimal (not that it's building from source either).
