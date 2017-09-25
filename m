From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegraf example doesn't generate correct toml file
Date: Mon, 25 Sep 2017 20:23:42 +0000
Message-ID: <27827.c332001058@nixpkgs.nixlore.dev>
In-Reply-To: <27827@nixpkgs.nixlore.dev>
References: <27827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27827#issuecomment-332001058
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's close, but it still has `[inputs]` and `[outputs]` at the top of each section. Not sure if that matter at all:

```
[inputs]

[[inputs.statsd]]
delete_timings = true
service_address = ":8125"

[outputs]

[[outputs.influxdb]]
database = "telegraf"
urls = ["http://localhost:8086"]

```
