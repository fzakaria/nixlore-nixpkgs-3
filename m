From: "kaayzouee" <kaayzouee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] misterdownloadmanager: init at 0.6.1
Date: Sat, 02 Jan 2027 15:20:34 +0000
Message-ID: <607250.r6590743395@nixpkgs.nixlore.dev>
In-Reply-To: <607250@nixpkgs.nixlore.dev>
References: <607250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607250#pullrequestreview-6590743395
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd highly recommend upstreaming `disable-self-update.patch`, `use-system-helpers.patch`, and `disable-auto-browser-registration.patch`. Also `fix-autostart-path.patch`... maybe? Upstream already has an issue tracking Nixpkgs support (anefzaoui/misterdownloadmanager#2742).

These are too costly to maintain, 370+ lines of downstream patches... sending them upstream might be better. Will need to change a lot though. The main issue with the current patches is that they repeatedly hardcode Nix-specific detection. I think the better way would be creating a packaging mechanism.

For instance, instead of repeatedly checking:
```nix
if crate::in_nix_store() {
    return None;
}
```
Upstream could introduce an optional feature, such as:
```
[features]
system-managed = []
system-helpers = []
external-browser-registration = []
```
Then downstream could enable those features during compilation. Nixpkgs could use something like:
```nix
buildFeatures = [
  "system-managed"
  "system-helpers"
  "external-browser-registration"
];
```
This might also benefit other linux distros rather than exclusively supporting Nix. Will need to test my theory though.
