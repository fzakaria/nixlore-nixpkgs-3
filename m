From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-node-exporter: Add module.
Date: Tue, 13 Sep 2016 10:31:09 +0000
Message-ID: <18515.c246640922@nixpkgs.nixlore.dev>
In-Reply-To: <18515@nixpkgs.nixlore.dev>
References: <18515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18515#issuecomment-246640922
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great stuff, thanks for your help! Tested the changes on my server, seems to work.

My reading of the systemd docs is that removing `after    = [ "network.target" ];` means we'll depend on `basic.target` automatically, so we'll run after the minimal booting (udev etc) is done. (removed it)
