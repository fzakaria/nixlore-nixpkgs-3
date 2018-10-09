From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i18n.defaultLocale is not respected in many programs
Date: Tue, 09 Oct 2018 12:32:57 +0000
Message-ID: <46569.c428173831@nixpkgs.nixlore.dev>
In-Reply-To: <46569@nixpkgs.nixlore.dev>
References: <46569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46569#issuecomment-428173831
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion 
I've been wrestling with Mozilla locale settings the last weeks .. maybe my observations can help you:
Firefox and Thunderbird learned a new pref recently (in about:prefs or in `prefs.js` file, as part of this Quantum initiative I guess): `intl.locale.requested`. It seems to default to "en-US". If it is changed to an empty string, Firefox/Thunderbird look for the `LANG` variable and use its value. However, this requires that the appropriate language pack addon is installed.
