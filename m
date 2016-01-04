From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softhsm: init -> 2.1.0
Date: Mon, 04 Jan 2016 15:00:18 +0000
Message-ID: <12071.c168699609@nixpkgs.nixlore.dev>
In-Reply-To: <12071@nixpkgs.nixlore.dev>
References: <12071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12071#issuecomment-168699609
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Softhsm is intended to be used mainly as a library [1], I'm told it in the typical usage scenario it is not actually necessary to configure it with systemd or the likes - if any configuration is needed at all, system variables will do. I've moved softhsm to development/libraries. 

I've also removed the unnecessary dependency on unzip, and checked that it still builds.

[1] https://wiki.opendnssec.org/display/SoftHSMDOCS/SoftHSM+Documentation+v2.0
