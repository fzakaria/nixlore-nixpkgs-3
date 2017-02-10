From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhparams module: initialize
Date: Fri, 10 Feb 2017 18:22:19 +0000
Message-ID: <22634.c279023888@nixpkgs.nixlore.dev>
In-Reply-To: <22634@nixpkgs.nixlore.dev>
References: <22634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22634#issuecomment-279023888
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we want to have a generic solution like my old PR I think that doing that in systemd is better since it greatly improves boot/switch times (imagine you'd need to wait for 3-4 dhparams to be created if done via activation script vs. doing this concurrently with other dhparams and other services).
