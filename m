From: "chexxor" <chexxor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ZNC module
Date: Sat, 24 May 2014 14:12:13 +0000
Message-ID: <2582.c44088375@nixpkgs.nixlore.dev>
In-Reply-To: <2582@nixpkgs.nixlore.dev>
References: <2582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2582#issuecomment-44088375
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I didn't know that ZNC had modules in NixPkgs. Very cool.

If we do support specifying ZNC modules, we must add a `LoadModule X` line to the `znc.conf` file for each module we want to include. I'm not sure where ZNC looks to find modules. Can I ask you to add the module thing?

Another idea: ZNC is designed to use the `znc.conf` file as a default config on initial run, then a user modifies it through the web admin interface. So, a NixOS-ZNC user has two options - manage the ZNC configuration through NixOS module options, or through the ZNC web admin interface.

To support that both use-cases, the module could have an option named "mutable", which specifies whether to overwrite the configuration file on every NixOS rebuild. Setting that to false would delete the `znc.conf` file every time, then rebuild from the defaults. We might want to consider removing the "default" prefix on the current options if we do that.
