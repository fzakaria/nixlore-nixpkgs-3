From: "acyuta108" <acyuta108@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: init at 3.1.5
Date: Wed, 27 Mar 2019 19:49:05 +0000
Message-ID: <56387.c477321381@nixpkgs.nixlore.dev>
In-Reply-To: <56387@nixpkgs.nixlore.dev>
References: <56387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56387#issuecomment-477321381
X-GitHub-Login: acyuta108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather not. I don't see the use and I actually foresee issues. 
For a UI developer it is straightforward to set these flags/envs and be aware that they are running the nix installed version of cypress. I am afraid that if we start "tucking under" the details, users might run into trouble when they need to override the settings and/or they might be confused if they use nix package manager along with the regular installed cypress (non-Nixos users) and lead to unexpected behavior.
I think it's better to keep it clean as it is. I can in fact create a pull request in the Cypress repo, to document this simple process for Nix users.

Besides, how would you even achieve that? When you run `cypress run`, this command calls the cypress in the `.node_modules/` folder which in turn decides where and how to run the actual binary. I would have to override the ./node_modules/.bin/cypress to wrap the CYPRESS_RUN_BINARY env.
Basically, it gets very messy.
