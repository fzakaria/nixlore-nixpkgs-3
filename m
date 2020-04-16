From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium extension that uses native messaging does not work
Date: Thu, 16 Apr 2020 01:03:30 +0000
Message-ID: <85342.c614354729@nixpkgs.nixlore.dev>
In-Reply-To: <85342@nixpkgs.nixlore.dev>
References: <85342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85342#issuecomment-614354729
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try adding the following line to your configuration:

```nix
{
  environment.etc."chromium/native-messaging-hosts/org.kde.plasma.browser_integration.json".source = "${pkgs.plasma-browser-integration}/etc/chromium/native-messaging-hosts/org.kde.plasma.browser_integration.json";
}
```
