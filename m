From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cinnamon.xapps: init at 1.6.8
Date: Sat, 14 Dec 2019 18:01:35 +0000
Message-ID: <75138.c565738743@nixpkgs.nixlore.dev>
In-Reply-To: <75138@nixpkgs.nixlore.dev>
References: <75138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75138#issuecomment-565738743
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you want it to remain in python-modules, so that it can be used by other packages, you need to patch the call. Something like `popen("inixi",...)` -> `popen("${inixi-package}/bin/inxi",...`

Patching is required because you can't count on any type of wrapping :(

If it's an application (and not meant to be imported by other packages), then you can do as much wrapping as you would like
