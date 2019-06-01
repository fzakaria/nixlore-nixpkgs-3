From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cura: support plugins, add octoprint-plugin
Date: Sat, 01 Jun 2019 10:10:00 +0000
Message-ID: <59159.c497931667@nixpkgs.nixlore.dev>
In-Reply-To: <59159@nixpkgs.nixlore.dev>
References: <59159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59159#issuecomment-497931667
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I completely missed this.  I tested it with `cura.override { plugins = [ curaPlugins.octoprint ]; }`, and I can successfully connect to my octoprint server.

Unfortunately there doesn't seem to be any easier way to register the plugins since cura looks for them in the installation directory.  But fortunately building cura is cheap, it's just copying python files.
