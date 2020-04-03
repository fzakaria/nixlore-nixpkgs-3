From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Home-assistant package integration test failure
Date: Fri, 03 Apr 2020 17:43:48 +0000
Message-ID: <82441.c608573100@nixpkgs.nixlore.dev>
In-Reply-To: <82441@nixpkgs.nixlore.dev>
References: <82441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82441#issuecomment-608573100
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've created a minimal 'config' directory which can be included in the home-assistant test (but not sure how to do so).
[config.zip](https://github.com/NixOS/nixpkgs/files/4428968/config.zip)

Credentials for the accounts:

username: `testuser`
password: `testing`
long-lived access token (valid for 10yrs from yesterday): `eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiIxOTgxYzBiMDUyY2M0NGY5YmZkMWJiMTE3ZDAwMTYzMCIsImlhdCI6MTU4NTg2MDM1NSwiZXhwIjoxOTAxMjIwMzU1fQ.wDx84NmvlfJjyCE9mK70Njx-1luavPECcPk6mU-a1xM`

Instead of the `password` argument in hass-cli, the `token` argument should be used with the given token. Not sure about curl, probably the `Authentication: Bearer` header shall be used.
