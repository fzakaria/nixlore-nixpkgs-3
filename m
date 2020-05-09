From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeek: add zeek module and fix zeekctl to deploy it.
Date: Sat, 09 May 2020 02:36:43 +0000
Message-ID: <86494.c626092214@nixpkgs.nixlore.dev>
In-Reply-To: <86494@nixpkgs.nixlore.dev>
References: <86494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86494#issuecomment-626092214
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add Option: to override some arguments that alternative installs Zeek's plugin or not.

test `package` of Zeek setting:
```
 services.zeek = {
   enable = true;
   standalone = true;
   interface = "eno1";
   listenAddress = "localhost";
   package = pkgs.zeek.override{ KafkaPlugin = true; PostgresqlPlugin = true;};
   privateScript = ''                                                          
   @load /home/gtrun/project/hardenedlinux-zeek-script/scripts/zeek-query.zeek 
   '';
 };
```
