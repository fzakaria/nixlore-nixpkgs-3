From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtimed fails to set time zone
Date: Wed, 30 Nov 2022 22:12:47 +0000
Message-ID: <68489.c1332798989@nixpkgs.nixlore.dev>
In-Reply-To: <68489@nixpkgs.nixlore.dev>
References: <68489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-1332798989
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovesegfault I just applied [this change](https://gitlab.com/engmark/root/-/merge_requests/257/diffs) on 22.11, and it did not work. The relevant services just keep restarting:

```console
$ journalctl --follow --output=cat --unit geoclue.service
Starting Location Lookup Service...
Started Location Lookup Service.
Service not used for 60 seconds. Shutting down..
geoclue.service: Deactivated successfully.
Starting Location Lookup Service...
Started Location Lookup Service.
Service not used for 60 seconds. Shutting down..
geoclue.service: Deactivated successfully.
Starting Location Lookup Service...
Started Location Lookup Service.
```

```console
$ journalctl --follow --output=cat --unit localtimed-geoclue-agent.service
Starting localtimed-geoclue-agent.service...
Started localtimed-geoclue-agent.service.
Geolocation service not in use
Geolocation service not in use
[…]
```
