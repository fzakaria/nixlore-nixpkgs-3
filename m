From: "chrisfarms" <chrisfarms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improvements for declarative nixos containers
Date: Thu, 19 Jun 2014 23:58:56 +0000
Message-ID: <3021.c46631775@nixpkgs.nixlore.dev>
In-Reply-To: <3021@nixpkgs.nixlore.dev>
References: <3021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3021#issuecomment-46631775
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've discovered the root cause of the reloading issue ... `switch-to-configuration` treats all units in the form `template@instance.service` as if they **must** be instantiated from a template. However systemd allows you to create units in the form `template@instance.service` specifically for the cases where you want to override the template. 

It looks like this appeared around aa6fd9f8a25fbea1f73869ddcc02fd0aea1f4e91

@edolstra can you remember the reason for treating template instances that way?
In the latest commit I've reverted to using the template style to keep `nixos-container` happy, but to resolve the reloading issue I have changed the logic for detecting template instances during switch to check for the existence of unit files in /etc/systemd/system before deciding it is ephemeral. Does that make sense?
