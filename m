From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Thu, 04 Feb 2021 22:25:51 +0000
Message-ID: <73223.c773643751@nixpkgs.nixlore.dev>
In-Reply-To: <73223@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#issuecomment-773643751
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin you must be missing some configuration here because `nginx` and `wwwrun` wouldn't have permission to read the sockets created here. Maybe you forgot to add `users.users.nginx.extraGroups = [ "test-01" "test-02" ];` to the example you posted?
