From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] php.buildEnv: Make the exported php package overridable, improve handling of currently enabled extensions, etc
Date: Fri, 24 Apr 2020 20:03:46 +0000
Message-ID: <85026.c619214928@nixpkgs.nixlore.dev>
In-Reply-To: <85026@nixpkgs.nixlore.dev>
References: <85026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85026#issuecomment-619214928
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin First of all, you should make the `php-unit` build an attribute of `unit`, so it can be built on from the module / config. Then, in the module or config, you can add the extensions you want with `unit.php.withExtensions` and access the `php.ini` file through its `phpIni` attribute. All this assumes you're using the changes in this PR.
