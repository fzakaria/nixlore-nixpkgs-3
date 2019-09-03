From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: 20190701_a -> 20190901_a
Date: Tue, 03 Sep 2019 20:14:02 +0000
Message-ID: <65726.c527621077@nixpkgs.nixlore.dev>
In-Reply-To: <65726@nixpkgs.nixlore.dev>
References: <65726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65726#issuecomment-527621077
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some investigations, I've found that the configuration script for `gildas` calls `python-config --libs`, which returns: `-lpython2.7 -ldl -framework CoreFoundation`. This fails because `ld` does not look for frameworks in the standard locations.
