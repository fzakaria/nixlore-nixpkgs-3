From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer/tools: Avoid duplicate LUKS device entries in hw config
Date: Tue, 22 Jan 2019 09:41:55 +0000
Message-ID: <54339.c456333969@nixpkgs.nixlore.dev>
In-Reply-To: <54339@nixpkgs.nixlore.dev>
References: <54339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54339#issuecomment-456333969
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not very familiar, correct me if I'm wrong.

A LUKS device can have multiple FS inside. Are those different mount points? Currently I see you're checking if there's a duplicate entry, for the whole LUKS device. If there are multiple mount points inside the LUKS device, they should be iterated over and added to the config. Is that happening?
