From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.overcommit: init at 0.46.0
Date: Fri, 18 Jan 2019 18:11:42 +0000
Message-ID: <54263.c455637662@nixpkgs.nixlore.dev>
In-Reply-To: <54263@nixpkgs.nixlore.dev>
References: <54263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54263#issuecomment-455637662
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To use overcommit, it will copy some files (namely `template-dir/hooks/*`) into the `.git/hooks` directory of a git repo where you want to install it. The problem is that the gem overcommit is required in these scripts (via `require 'overcommit`) but can't be found. I have no idea how to fix this. Updating the `LOAD_PATH` in gemset-config doesn't work..

Does anyone have an idea?
