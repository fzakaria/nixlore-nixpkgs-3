From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to have systemd unit files disabled at boot?
Date: Sun, 11 Sep 2016 19:19:10 +0000
Message-ID: <18517.c246198566@nixpkgs.nixlore.dev>
In-Reply-To: <18517@nixpkgs.nixlore.dev>
References: <18517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18517#issuecomment-246198566
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's a service you're defining yourself in your configuration.nix, setting "wantedBy = [ ]" for the service should do it. If it's a Nixos service you might have to mkForce that value. (Assuming that no other service pull in your service.)
