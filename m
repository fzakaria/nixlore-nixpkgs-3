From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: clean up old versions of packages
Date: Mon, 01 May 2017 05:48:43 +0000
Message-ID: <25375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25375
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Occasionally we add multiple versions of Python libraries because certain packages cannot use the current/latest version. Sometimes these older versions are left behind or upgrading to the latest version wasn't attempted. Let's check whether we still need all these old versions.

The following is a list of attributes that contain a version (thanks to @orivej) and that could be older versions.

- [ ] amqp_1. Needed for kombu_3 which is needed for oslo which isn't maintained.
- [ ] click_5. Needed for platformio. @mogorman (note that your handle doesn't match your GH name)
- [ ] kombu_3. See amgp_1.
- [x] beautifulsoup4. Upstream name.
- [x] boto3. Upstream name
- [x] deform2. Duplicate 63550e35fb4f4de3f0ecd6c294f62f2088826c4c
- [x] gmpy2. Upstream name.
- [x] pycurl2. Upstream name.
- [x] pyparsing1. Used in mwlib. 6c467b7448c25d25ddbe9f7dec22303305386dbc
- [x] pyro3. Upstream name is `Pyro`. Package is only used by `openopc` https://github.com/NixOS/nixpkgs/commit/f6dd52cd6933e401cc79f4381ac6eaca98ec3f35
- [x] requests2. We should rename this to `requests` and see whether we can get rid of the current `requests`. https://github.com/NixOS/nixpkgs/commit/f63eb5857352705665411130d4f1638d55dd8c58
- [x] tqdm4. a33f9b0ff0e59d642a57511037f01dc67f02922c
- [x] beautifulsoup_4_1_3. Only used by flexget. See https://github.com/NixOS/nixpkgs/pull/21636 https://github.com/NixOS/nixpkgs/commit/c1cbae5a1e2a36454ddbe3160dc0759413e8538a
- [x] dateutil_2_2 Only used by csvkit. @vrthra perhaps upgrade csvkit? https://github.com/NixOS/nixpkgs/pull/25404
- [ ] dateutil_1_5. Used by couple older packages.
- [x] dateutil_2_1. Only needed by flexget https://github.com/NixOS/nixpkgs/pull/21636 https://github.com/NixOS/nixpkgs/commit/c1cbae5a1e2a36454ddbe3160dc0759413e8538a
- [x] pathspec 0.3.4: Only used by pants. @copumpkin does pants really need this version? Looking at its setup.py it is very conservative with its dependencies. https://github.com/NixOS/nixpkgs/commit/afad43064b6139f3bd93e75bc1b9433cab8a7c78
- [x] django_1_9. @lsix I know this has been brought up before, but which versions are we going to keep again?
- [x] django_1_8
- [x] django_1_6
- [x] lxml_3_5. Not used at all so lets get rid of it. d3cebfb907f71dfc2352ba2b6907cd406653abee
- [x] mccabe_0_5. Not used at all so lets get rid of it. 12b2fbf7fb2a56ed0b156a22435da8262ea20b89
- [x] openpyxl_2_2_0_b1. @vrthra another dependency of csvkit. https://github.com/NixOS/nixpkgs/pull/25404
- [ ] pymongo_2_9_1. Used by eve and flask-pymongo. Both expressions don't seem to be maintained. 
- [x] sqlalchemy8. Needed for two packages but its been broken for a long time. Let's remove it. 1376c661a9487f58ac0a8ceac339aebb86ab3452
- [x] sqlalchemy_1_0. This will be the only version left.
- [x] zc_buildout2 @garbas which versions do we need? 63993e7e1fc767e07ad0623cda39f91c0999c378
- [x] zc_buildout221
- [x] zc_buildout171
- [x] zc_buildout152
- [x] billiard_33. Not used. Let's remove it. 4847ef5428498f2978ef1b8acb6f9400ef828a1f
- [x] llfuse-0-41. Only used for attic. @bjornfor attic isn't maintained. Are we going to keep the expressions? https://github.com/NixOS/nixpkgs/commit/e75096142cf2f55a22c599469a2de0ef9f0e58b6
- [x] boto-230. Only used by gsutil which is an application with strict requirements. gsutil should probably be moved out of python-packages.nix along with its specific requirements. 7491bc98e98dc58c7be6646f318525dfc96a8f88

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25375
