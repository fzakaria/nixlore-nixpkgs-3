From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lighttpd: add Nextcloud sub-service
Date: Thu, 20 Oct 2016 06:03:25 +0000
Message-ID: <19703.c255016812@nixpkgs.nixlore.dev>
In-Reply-To: <19703@nixpkgs.nixlore.dev>
References: <19703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19703#issuecomment-255016812
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz: Thanks for the feedback. I agree about an abstraction for webapps. I've been thinking that an easy first step would be to move current webserver sub-services to separate webapps directory in nixpkgs and make each service have options for _all_ webservers. Then there is the special `webapp.<name>.backend` option (being an enum of `["nginx" "lighttpd" "apache"]`) that selects which webserver configuration to use.
