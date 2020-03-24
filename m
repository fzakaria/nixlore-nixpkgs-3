From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bump terraform providers
Date: Tue, 24 Mar 2020 12:35:20 +0000
Message-ID: <83279.c603213034@nixpkgs.nixlore.dev>
In-Reply-To: <83279@nixpkgs.nixlore.dev>
References: <83279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83279#issuecomment-603213034
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When checking out and building the provider manually, there seems to be some differing behaviour:

```
$ GO111MODULE=off go build
google/config.go:51:2: code in directory /home/zimbatm/go/src/github.com/terraform-providers/terraform-provider-google/vendor/google.golang.org/api/sqladmin/v1beta4 expects import "google.golang.org/api/sql/v1beta4"
```
(fails)

```
$ GO111MODULE=on go build -mod=vendor                                                                                       
```
(succeeds)
