From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: init at 0.62.1
Date: Thu, 25 Jan 2018 13:16:21 +0000
Message-ID: <34188.c360463493@nixpkgs.nixlore.dev>
In-Reply-To: <34188@nixpkgs.nixlore.dev>
References: <34188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34188#issuecomment-360463493
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I have added a `config` option that allows specifying the `configuration.yaml` as a Nix attribute set. However, I wasn't sure how to deal with the case of an existing `configuration.yaml` file. I decided to simply delete the old one in this case.
See https://github.com/dotlambda/nixpkgs/blob/home-assistant/nixos/modules/services/misc/home-assistant.nix#L58.
