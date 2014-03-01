From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add Chrome's libpdf and pepper flash binary plugins
Date: Sat, 01 Mar 2014 01:45:43 +0000
Message-ID: <1798.c36412100@nixpkgs.nixlore.dev>
In-Reply-To: <1798@nixpkgs.nixlore.dev>
References: <1798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1798#issuecomment-36412100
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did the following changes since the last push:
- Use DEB packages instead of RPMs (removes 'rpm' and 'cpio' dependencies)
- Converted update.sh script to Python and made it generate DEB sources
- Added DEB sources for beta and dev channels
- Moved the pepper plugin handling from the Firefox wrapper to the Chromium wrapper
- Updated Chromium beta and dev channels
- Credited @PkmX for his original work

Still missing:
- Make the Chromium wrapper use the beta or dev versions of the plugins when the user selects the beta or dev channel
