From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: replace ssmtp with system-sendmail
Date: Sat, 06 Apr 2019 12:39:45 +0000
Message-ID: <59056.r223539882@nixpkgs.nixlore.dev>
In-Reply-To: <59056@nixpkgs.nixlore.dev>
References: <59056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59056#pullrequestreview-223539882
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me!

cc @globin @etu as maintainers for PHP if you know whether there would be issues with a `sendmail` in path that always fail.

Context: currently if `directDelivery` isn't set then there is no `sendmail` in path. Following this change, even if `directDelivery` is set, there will be a `sendmail` in path, but it will fail unless there is a `sendmail` globally installed.

Reviewed-by: Ekleog <Ekleog@users.noreply.github.com>
