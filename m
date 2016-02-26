From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collectd: allow mysql to be null
Date: Fri, 26 Feb 2016 10:48:15 +0000
Message-ID: <13475.c189218122@nixpkgs.nixlore.dev>
In-Reply-To: <13475@nixpkgs.nixlore.dev>
References: <13475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13475#issuecomment-189218122
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you change it to libmysql and then fix it in `callPackage { libmysql = mysql.lib; };` ? That way it's quite explicit that we only need the lib. It would tie in well with another bigger PR as well.
