From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Cups_(canon_pixma_mg6150)_=E2=80=9CColor_Manager:_no_profiles_s?= =?utf-8?q?pecified_in_PPD=E2=80=9D?=
Date: Tue, 18 Oct 2016 15:28:25 +0000
Message-ID: <19653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19653
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

current master (but problem existed for > half a year now).

I add my printer like so:

```
Description:    Canon MG6100 series
Location:   
Driver: Canon PIXMA MG6150 - CUPS+Gutenprint v5.2.11 (color, 2-sided printing)
Connection: usb://Canon/MG6100%20series?serial=13DC2C&interface=1
Defaults:   job-sheets=none, none media=iso_a4_210x297mm sides=one-sided
```

and when I try to print a document, it changes the job state to `"Color Manager: no profiles specified in PPD"`.

The log looks like this:

```
Oct 18 17:27:29 katara cupsd[16395]: REQUEST localhost - - "POST /printers/Canon_MG6100_series HTTP/1.1" 200 296224 Print-Job successful-ok
Oct 18 17:27:29 katara cupsd[16395]: Color Manager: no profiles specified in PPD
Oct 18 17:27:29 katara cupsd[16395]: Sending data to printer.
"Color Manager: no profiles specified in PPD
```

Maybe someone has some experience with cups?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19653
