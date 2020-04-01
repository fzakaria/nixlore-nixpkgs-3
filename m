From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OfBorg down
Date: Wed, 01 Apr 2020 16:46:36 +0000
Message-ID: <83929.c607363699@nixpkgs.nixlore.dev>
In-Reply-To: <83929@nixpkgs.nixlore.dev>
References: <83929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83929#issuecomment-607363699
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the main issue is that we have 2 ways of declaring that geoclue2 should be used:

  - services.geoclue2.enable
  - location.provider

I think the correct course of action would be to eliminate one of these options. Seeing as location.provider is stringly typed, and only used to set `services.geoclue2.enable = true;`, I think it can be removed.
