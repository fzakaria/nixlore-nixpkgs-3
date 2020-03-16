From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: smartd module notification emails report "lack of SMART capability"
Date: Mon, 16 Mar 2020 19:52:32 +0000
Message-ID: <82744.c599730159@nixpkgs.nixlore.dev>
In-Reply-To: <82744@nixpkgs.nixlore.dev>
References: <82744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82744#issuecomment-599730159
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have had the same issue. Here is a excerpt from my logs of a mail from an actual disk misbehaviour (happened on 2019-10-13):

```
[...]
The following warning/error was logged by the smartd daemon:

Device: /dev/sde [SAT], ATA error count increased from 0 to 2
[...]
SMART support is:     Unavailable - device lacks SMART capability.
[...]
```

From this I'm guessing that the notification system from SMART data does work, but at the moment of "getting more information" before sending the mail, something goes wrong.
