From: "shmish111" <shmish111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/riemann: refactor config
Date: Tue, 14 Aug 2018 23:08:07 +0000
Message-ID: <44341.c413044192@nixpkgs.nixlore.dev>
In-Reply-To: <44341@nixpkgs.nixlore.dev>
References: <44341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44341#issuecomment-413044192
X-GitHub-Login: shmish111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil `configFiles` is only suitable for basic deployments since it just uses `load-file` at the *end* of the configuration. You could in theory get things done like this but it doesn't allow you to set up a proper Clojure project to do complex development of riemann config. Riemann has a built in mechanism to allow this in that it will add all Clojure files in the directory of the config file onto the classpath. The current nix module solution of `load-file` is not really suitable, I've left it in here as it is workable and presumably some people are already doing that so we should maintain backward compatibility however it should not be the recommended solution. I am using my fork in production which enables me to setup my Riemann config as a leiningen project and just copy the source files across to the nix config.
