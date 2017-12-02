From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: logstash listening to 0.0.0.0 by default
Date: Sat, 02 Dec 2017 19:53:37 +0000
Message-ID: <32262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32262
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since https://github.com/NixOS/nixpkgs/commit/fc7098abf772ad5b4e737f4e6df1fd8b7e9e7f2b the `services.logstash.listenAddress` defaults to `0.0.0.0` -- listening to all IP addresses.

I'm not sure that is a good default from a security perspective, as logging infrastructure is usually used internally only.

I propose to change the default to `127.0.0.1` instead, as it is for `services.elasticsearch.listenAddress`.

CC @basvandijk @cstrahan @rickynils @apeschar @phile314 @bjornfor @mbbx6spp @rbvermaa @offlinehacker as recent committers to that module.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32262
