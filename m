From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd.time manpage broken
Date: Mon, 26 Sep 2016 21:14:13 +0000
Message-ID: <18986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18986
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the section `Calendar description` there is a bug, and the manpage starts again from the beginning, but then only for a small part. This means sections after that are completely left out (and the manpage is unusable).

```
CALENDAR EVENTS
       Calendar events may be used to refer to one or more points in time in a single expression. They form a superset of the absolute timestamps explained above:

           Thu,Fri 2012-*-1,5 11:12:13

       The above refers to 11:12:13 of the first or fifth day of any month of the year 2012, but only if that day is a Thursday or Friday.

       The weekday specification is optional. If specified, it should consist of one or more English language weekday names, either in the abbreviated (Wed) or non-abbreviated (Wednesday) form
       (case does not matter), separated by commas. Specifying two weekdays separated by ".."  refers to a range of continuous weekdays.  "," and ".."  may be combined freely.

       In the date and time specifications, any component may be specified as "*" in which case any value will match. Alternatively, each component can be specified as a list of values separated
       by commas. Values may also be suffixed with "/" and a repetition value, which indicates that the value itself and the value plus all multiples of the repetition value are matched.'

SYSTEMD.TIME(7)                                                                            systemd.time                                                                            SYSTEMD.TIME(7)

NAME
       systemd.time - Time and date specifications

DESCRIPTION
       In systemd, timestamps, time spans, and calendar events are displayed and may be specified in closely related syntaxes.

DISPLAYING TIME SPANS
       Time spans refer to time durations. On display, systemd will present time spans as a space-separated series of time values each suffixed by a time unit.

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18986
