From: "archseer" <archseer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate to cgroupsv2
Date: Fri, 04 Dec 2020 05:35:01 +0000
Message-ID: <73800.c738575794@nixpkgs.nixlore.dev>
In-Reply-To: <73800@nixpkgs.nixlore.dev>
References: <73800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73800#issuecomment-738575794
X-GitHub-Login: archseer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: `security.hideProcessInformation` doesn't work with systemd and is now completely broken with cgroupsv2:

https://github.com/systemd/systemd/issues/12955

We might want to use an assertion for it in the security module because I just learned it the hard way after upgrading.
