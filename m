From: "lucasbclarke" <lucasbclarke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mousam: package broken
Date: Tue, 22 Dec 2026 21:16:16 +0000
Message-ID: <606118.c7967994377@nixpkgs.nixlore.dev>
In-Reply-To: <606118@nixpkgs.nixlore.dev>
References: <606118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606118#issuecomment-7967994377
X-GitHub-Login: lucasbclarke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have installed and tested the package myself and it seems to be working on my system.

After investigating your error with the assistance of chatgpt, and looking through the relevant CORE_Helpers.py and Gsettings schema it appears as though the issue is coming from a malformed JSON entry in the added-cities setting.

The schema on my system (io.github.amit9838.mousam.gschema.xml) defines added-cities as an empty string array by default:

`<key name="added-cities" type="as">
`    <default>[]</default>
`</key>

Could you please run

`gsettings get io.github.amit9838.mousam added-cities
`

and

`dconf dump /io/github/amit9838/mousam/
`
and share their output?

I'd like to compare your settings with the defaults on my installation and check whether an invalid entry in added-cities might be responsible for the JSON decoding error.

Thanks, Lucas
