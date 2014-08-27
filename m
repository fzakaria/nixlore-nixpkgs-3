From: "nathan-gs" <nathan-gs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mesos: services definitions
Date: Wed, 27 Aug 2014 12:24:34 +0000
Message-ID: <3802.c53564767@nixpkgs.nixlore.dev>
In-Reply-To: <3802@nixpkgs.nixlore.dev>
References: <3802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3802#issuecomment-53564767
X-GitHub-Login: nathan-gs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mesos Slave should run as root (because it needs to launch containers & cgroups and launch processes (frameworks) under a different user). 
The master could potentially run as a different user.
