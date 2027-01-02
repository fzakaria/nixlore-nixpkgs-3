From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.spook: disable tests checking for exact version numbers
Date: Sat, 02 Jan 2027 03:04:13 +0000
Message-ID: <610403.r6587703190@nixpkgs.nixlore.dev>
In-Reply-To: <610403@nixpkgs.nixlore.dev>
References: <610403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610403#pullrequestreview-6587703190
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102030413.cMvM-HBaUZ-g5eQ86Hu10z1kQtLjK67M1vpcP8u0DK4@z>

Locally I had to disable one other test but haven't dug into why; succeeded with the following:

"tests/xray/links/test_hue.py::test_aiohue_is_the_one_home_assistant_runs"
"tests/xray/links/test_zwave_js.py::test_the_library_is_the_one_home_assistant_runs"

EDIT: I see, you're just blanket disabling all "matching version" tests. I suppose that's okay, though I routinely run into breakages when my zwave-js-server version doesn't match hass's version (and have made my own VM test as a pre-switch condition as a result), so these version mismatches sometimes have consequences.
