From: "chrisfarms" <chrisfarms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improvements for declarative nixos containers
Date: Sun, 22 Jun 2014 13:06:06 +0000
Message-ID: <3021.c46780663@nixpkgs.nixlore.dev>
In-Reply-To: <3021@nixpkgs.nixlore.dev>
References: <3021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3021#issuecomment-46780663
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think intuitively declarative containers _should_ default to auto-starting. I was certainly surprised when they didn't, Everything else that you define (like services) start after you `enable` them. If you don't want to be running persistent containers then I would expect most people to have reached for _imperative_ containers not defining them in configuration.nix. 

Maybe a better solution would be to add an `enable` option to each container so that they are more inline with service definitions. This might be nice to have anyway to make it easy to do things like enable/disable containers easily (say) by hostname and if the default was `enable=false` then anyone updating to this new style won't be bombarded with lots of unexpected running containers (but would have to go edit their config to enable their containers and set them up correctly). What do you think?
