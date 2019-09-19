From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add the browser `next`
Date: Thu, 19 Sep 2019 15:45:14 +0000
Message-ID: <68453.c533191758@nixpkgs.nixlore.dev>
In-Reply-To: <68453@nixpkgs.nixlore.dev>
References: <68453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68453#issuecomment-533191758
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

C-l appears to work (shows recent websites) and it looks like it's able to open the websites fine too, but the problem looks like it's just with the display. Here's the full log from startup to navigating to github
```
** Message: 08:27:52.315: Starting platform port
** Message: 08:27:52.378: Method name: window_make
** Message: 08:27:52.378: Method parameter(s): 1
** Message: 08:27:52.409: Method result(s): window id 1
** Message: 08:27:52.418: Method name: buffer_make
** Message: 08:27:52.418: Method parameter(s): buffer ID 1, options {'cookies-path': '/home/matt/.local/share/next/cookies.txt'}
** Message: 08:27:52.422: Method result(s): buffer id 1
** Message: 08:27:52.430: Method name: window_active
** Message: 08:27:52.430: Method parameter(s): <no active window>
** Message: 08:27:52.433: Method name: window_active
** Message: 08:27:52.433: Method parameter(s): <no active window>
** Message: 08:27:52.442: Method name: minibuffer_evaluate_javascript
** Message: 08:27:52.442: Method parameter(s): window id 1, javascript (...)
** Message: 08:27:52.442: Method result(s): callback id 0
** Message: 08:27:52.445: Method name: window_set_minibuffer_height
** Message: 08:27:52.445: Method parameter(s): window id 1, minibuffer height 25
** Message: 08:27:52.445: Method result(s): minibuffer preferred height 0
** Message: 08:27:52.448: Method name: window_active
** Message: 08:27:52.448: Method parameter(s): 1
** Message: 08:27:52.457: Method name: minibuffer_evaluate_javascript
** Message: 08:27:52.457: Method parameter(s): window id 1, javascript (...)
** Message: 08:27:52.457: Method result(s): callback id 1
** Message: 08:27:52.463: Method name: window_active
** Message: 08:27:52.463: Method parameter(s): 1
** Message: 08:27:52.466: Method name: window_active
** Message: 08:27:52.466: Method parameter(s): 1
** Message: 08:27:52.469: Method name: minibuffer_evaluate_javascript
** Message: 08:27:52.469: Method parameter(s): window id 1, javascript (...)
** Message: 08:27:52.469: Method result(s): callback id 2
** Message: 08:27:52.472: Method name: window_set_minibuffer_height
** Message: 08:27:52.472: Method parameter(s): window id 1, minibuffer height 25
** Message: 08:27:52.472: Method result(s): minibuffer preferred height 0
** Message: 08:27:52.476: Method name: window_active
** Message: 08:27:52.476: Method parameter(s): 1
** Message: 08:27:52.479: Method name: minibuffer_evaluate_javascript
** Message: 08:27:52.479: Method parameter(s): window id 1, javascript (...)
** Message: 08:27:52.479: Method result(s): callback id 3
** Message: 08:27:52.483: Method name: buffer_evaluate_javascript
** Message: 08:27:52.483: Method parameter(s): buffer id 1, javascript (...)
** Message: 08:27:52.483: Method result(s): callback id 0
** Message: 08:27:52.486: Method name: window_active
** Message: 08:27:52.486: Method parameter(s): 1
** Message: 08:27:52.489: Method name: window_set_active_buffer
** Message: 08:27:52.489: Method parameter(s): window id 1, buffer id 1
** Message: 08:27:52.489: Window 1 switches from buffer (null) to 1 with URI (null)
** Message: 08:27:52.492: Method name: window_active
** Message: 08:27:52.492: Method parameter(s): 1
** Message: 08:27:52.495: Method name: buffer_evaluate_javascript
** Message: 08:27:52.495: Method parameter(s): buffer id 1, javascript (...)
** Message: 08:27:52.495: Method result(s): callback id 1
** Message: 08:27:52.498: Method name: window_set_active_buffer
** Message: 08:27:52.498: Method parameter(s): window id 1, buffer id 1
** Message: 08:27:52.498: Window 1 switches from buffer 1 to 1 with URI (null)
** Message: 08:27:52.501: Method name: window_active
** Message: 08:27:52.501: Method parameter(s): 1
** Message: 08:27:52.504: Method name: buffer_evaluate_javascript
** Message: 08:27:52.504: Method parameter(s): buffer id 1, javascript (...)
** Message: 08:27:52.504: Method result(s): callback id 2
** Message: 08:27:52.508: RPC message: minibuffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 0)
** Message: 08:27:52.508: RPC message: minibuffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 1)
** Message: 08:27:52.508: RPC message: minibuffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 2)
** Message: 08:27:52.508: RPC message: minibuffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 3)
Cannot create EGL window surface: EGL_BAD_MATCH
** Message: 08:27:52.543: RPC message: buffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 0)
** Message: 08:27:52.584: RPC message: buffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 1)
** Message: 08:27:52.584: RPC message: buffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 2)
** Message: 08:27:52.589: Method name: window_set_title
** Message: 08:27:52.589: Method parameter(s): 1, Next - *Help*
** Message: 08:27:52.593: Method name: window_set_title
** Message: 08:27:52.593: Method parameter(s): 1, Next - *Help*
** Message: 08:28:26.278: RPC message: push_input_event (keycode, keystring, modifiers, x, y, low level data, window id) = (36, 'RETURN', ['R'], -1.0, -1.0, 65293, '1')
** Message: 08:28:26.281: Method name: generate_input_event
** Message: 08:28:26.281: Method parameter(s): window id '1', hardware_keycode 36, keyval 65293, modifiers 0
** Message: 08:32:23.548: RPC message: push_input_event (keycode, keystring, modifiers, x, y, low level data, window id) = (46, 'l', ['C'], -1.0, -1.0, 108, '1')
** Message: 08:32:23.553: Method name: window_active
** Message: 08:32:23.553: Method parameter(s): 1
** Message: 08:32:23.556: Method name: window_active
** Message: 08:32:23.556: Method parameter(s): 1
** Message: 08:32:23.559: Method name: minibuffer_evaluate_javascript
** Message: 08:32:23.559: Method parameter(s): window id 1, javascript (...)
** Message: 08:32:23.559: Method result(s): callback id 4
** Message: 08:32:23.561: RPC message: minibuffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 4)
** Message: 08:32:23.563: Method name: window_active
** Message: 08:32:23.563: Method parameter(s): 1
** Message: 08:32:23.566: Method name: minibuffer_evaluate_javascript
** Message: 08:32:23.566: Method parameter(s): window id 1, javascript (...)
** Message: 08:32:23.566: Method result(s): callback id 5
** Message: 08:32:23.569: RPC message: minibuffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 5)
** Message: 08:32:23.570: Method name: window_active
** Message: 08:32:23.570: Method parameter(s): 1
** Message: 08:32:23.573: Method name: window_active
** Message: 08:32:23.573: Method parameter(s): 1
** Message: 08:32:23.582: Method name: window_active
** Message: 08:32:23.582: Method parameter(s): 1
** Message: 08:32:23.585: Method name: minibuffer_evaluate_javascript
** Message: 08:32:23.585: Method parameter(s): window id 1, javascript (...)
** Message: 08:32:23.585: Method result(s): callback id 6
** Message: 08:32:23.586: RPC message: minibuffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 6)
** Message: 08:32:23.588: Method name: window_active
** Message: 08:32:23.588: Method parameter(s): 1
** Message: 08:32:23.591: Method name: window_set_minibuffer_height
** Message: 08:32:23.591: Method parameter(s): window id 1, minibuffer height 200
** Message: 08:32:23.591: Method result(s): minibuffer preferred height 0
** Message: 08:32:23.624: RPC message: push_input_event (keycode, keystring, modifiers, x, y, low level data, window id) = (46, 'l', ['C', 'R'], -1.0, -1.0, 108, '1')
** Message: 08:32:25.639: RPC message: push_input_event (keycode, keystring, modifiers, x, y, low level data, window id) = (36, 'RETURN', @as [], -1.0, -1.0, 65293, '1')
** Message: 08:32:25.642: Method name: window_active
** Message: 08:32:25.642: Method parameter(s): 1
** Message: 08:32:25.645: Method name: window_active
** Message: 08:32:25.645: Method parameter(s): 1
** Message: 08:32:25.648: Method name: window_active
** Message: 08:32:25.648: Method parameter(s): 1
** Message: 08:32:25.651: Method name: minibuffer_evaluate_javascript
** Message: 08:32:25.651: Method parameter(s): window id 1, javascript (...)
** Message: 08:32:25.651: Method result(s): callback id 7
** Message: 08:32:25.652: RPC message: minibuffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 7)
** Message: 08:32:25.654: Method name: window_set_minibuffer_height
** Message: 08:32:25.654: Method parameter(s): window id 1, minibuffer height 25
** Message: 08:32:25.654: Method result(s): minibuffer preferred height 0
** Message: 08:32:25.657: Method name: window_active
** Message: 08:32:25.657: Method parameter(s): 1
** Message: 08:32:25.661: Method name: minibuffer_evaluate_javascript
** Message: 08:32:25.661: Method parameter(s): window id 1, javascript (...)
** Message: 08:32:25.661: Method result(s): callback id 8
** Message: 08:32:25.661: RPC message: minibuffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 8)
** Message: 08:32:25.664: Method name: window_set_minibuffer_height
** Message: 08:32:25.664: Method parameter(s): window id 1, minibuffer height 25
** Message: 08:32:25.664: Method result(s): minibuffer preferred height 0
** Message: 08:32:25.667: Method name: window_active
** Message: 08:32:25.667: Method parameter(s): 1
** Message: 08:32:25.670: Method name: window_active
** Message: 08:32:25.670: Method parameter(s): 1
** Message: 08:32:25.688: Method name: window_active
** Message: 08:32:25.688: Method parameter(s): 1
** Message: 08:32:25.691: Method name: window_active
** Message: 08:32:25.691: Method parameter(s): 1
** Message: 08:32:25.729: Method name: buffer_evaluate_javascript
** Message: 08:32:25.729: Method parameter(s): buffer id 1, javascript (...)
** Message: 08:32:25.729: Method result(s): callback id 3
** Message: 08:32:25.731: RPC message: buffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 3)
** Message: 08:32:25.731: RPC message: request_resource (buffer id, URI, cookies, event_type, is_new_window, is_known_type, button, modifiers) = ('1', 'https://github.com/', '_octo=GH1.1.53549842.1568309574; logged_in=no; _ga=GA1.2.262583195.1568309575', 'other', false, true, 'button0', @as [])
** Message: 08:32:25.743: RPC message: push_input_event (keycode, keystring, modifiers, x, y, low level data, window id) = (36, 'RETURN', ['R'], -1.0, -1.0, 65293, '1')
** Message: 08:32:25.746: Method name: generate_input_event
** Message: 08:32:25.746: Method parameter(s): window id '1', hardware_keycode 36, keyval 65293, modifiers 0
** Message: 08:32:26.089: RPC message: request_resource (buffer id, URI, cookies, event_type, is_new_window, is_known_type, button, modifiers) = ('1', 'https://github.com/', '_octo=GH1.1.53549842.1568309574; logged_in=no; _ga=GA1.2.262583195.1568309575; has_recent_activity=1; _gh_sess=MXpOL2lNc0djTW1qRThLY1Bhd3JJdzdabkEraDBoL2VFZnBqWDVXczFyUGt5TTBJTzcrUnBZcmcwcXBFSVFoTklrbFpQVjVnd1RpSmdDOVRXNUFDaDZPa1BlUlVmdE40N3JsL0ovc3RaT0Nkb2dlR0pFS2N0TmxBR1ZIZXQ3THFoTTBmbzFrU2YxcmR4YVdmb3gzU2hRPT0tLXRSNW5jSjF6dXorUHo5YUtZeTU4aGc9PQ%3D%3D--db7e7c13e8d4181da48d2ecdc5332cc76b3f3a50', 'other', false, true, '', @as [])
** Message: 08:32:26.091: RPC message: buffer_did_commit_navigation ('1', 'https://github.com/')
** Message: 08:32:26.091: RPC message: buffer_did_commit_navigation ('1', 'https://github.com/')
** Message: 08:32:26.094: Method name: window_active
** Message: 08:32:26.094: Method parameter(s): 1
** Message: 08:32:26.097: Method name: buffer_evaluate_javascript
** Message: 08:32:26.097: Method parameter(s): buffer id 1, javascript (...)
** Message: 08:32:26.097: Method result(s): callback id 4
** Message: 08:32:26.100: Method name: window_active
** Message: 08:32:26.100: Method parameter(s): 1
** Message: 08:32:26.103: Method name: window_active
** Message: 08:32:26.103: Method parameter(s): 1
** Message: 08:32:26.106: Method name: window_active
** Message: 08:32:26.106: Method parameter(s): 1
** Message: 08:32:26.109: Method name: buffer_evaluate_javascript
** Message: 08:32:26.109: Method parameter(s): buffer id 1, javascript (...)
** Message: 08:32:26.109: Method result(s): callback id 5
** Message: 08:32:26.110: RPC message: buffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 4)
** Message: 08:32:26.110: RPC message: buffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 5)
** Message: 08:32:26.113: Method name: window_active
** Message: 08:32:26.113: Method parameter(s): 1
** Message: 08:32:26.116: Method name: window_active
** Message: 08:32:26.116: Method parameter(s): 1
** Message: 08:32:26.141: Method name: window_active
** Message: 08:32:26.141: Method parameter(s): 1
** Message: 08:32:26.144: Method name: window_active
** Message: 08:32:26.144: Method parameter(s): 1
** Message: 08:32:26.147: Method name: minibuffer_evaluate_javascript
** Message: 08:32:26.147: Method parameter(s): window id 1, javascript (...)
** Message: 08:32:26.147: Method result(s): callback id 9
** Message: 08:32:26.148: RPC message: minibuffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 9)
** Message: 08:32:26.150: Method name: window_set_minibuffer_height
** Message: 08:32:26.151: Method parameter(s): window id 1, minibuffer height 25
** Message: 08:32:26.151: Method result(s): minibuffer preferred height 0
** Message: 08:32:26.153: Method name: window_active
** Message: 08:32:26.153: Method parameter(s): 1
** Message: 08:32:26.156: Method name: minibuffer_evaluate_javascript
** Message: 08:32:26.157: Method parameter(s): window id 1, javascript (...)
** Message: 08:32:26.157: Method result(s): callback id 10
** Message: 08:32:26.157: RPC message: minibuffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 10)
** Message: 08:32:26.159: Method name: window_active
** Message: 08:32:26.159: Method parameter(s): 1
** Message: 08:32:26.162: Method name: buffer_evaluate_javascript
** Message: 08:32:26.162: Method parameter(s): buffer id 1, javascript (...)
** Message: 08:32:26.162: Method result(s): callback id 6
** Message: 08:32:26.165: Method name: window_active
** Message: 08:32:26.165: Method parameter(s): 1
** Message: 08:32:26.166: RPC message: buffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 6)
** Message: 08:32:26.168: Method name: window_active
** Message: 08:32:26.168: Method parameter(s): 1
** Message: 08:32:26.171: Method name: window_active
** Message: 08:32:26.171: Method parameter(s): 1
** Message: 08:32:26.174: Method name: buffer_evaluate_javascript
** Message: 08:32:26.174: Method parameter(s): buffer id 1, javascript (...)
** Message: 08:32:26.174: Method result(s): callback id 7
** Message: 08:32:26.174: RPC message: buffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 7)
** Message: 08:32:26.177: Method name: window_active
** Message: 08:32:26.177: Method parameter(s): 1
** Message: 08:32:26.180: Method name: window_active
** Message: 08:32:26.180: Method parameter(s): 1
** Message: 08:32:26.183: Method name: minibuffer_evaluate_javascript
** Message: 08:32:26.183: Method parameter(s): window id 1, javascript (...)
** Message: 08:32:26.183: Method result(s): callback id 11
** Message: 08:32:26.183: RPC message: minibuffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 11)
** Message: 08:32:26.186: Method name: window_set_minibuffer_height
** Message: 08:32:26.186: Method parameter(s): window id 1, minibuffer height 25
** Message: 08:32:26.186: Method result(s): minibuffer preferred height 0
** Message: 08:32:26.189: Method name: window_active
** Message: 08:32:26.189: Method parameter(s): 1
** Message: 08:32:26.193: Method name: minibuffer_evaluate_javascript
** Message: 08:32:26.193: Method parameter(s): window id 1, javascript (...)
** Message: 08:32:26.193: Method result(s): callback id 12
** Message: 08:32:26.193: RPC message: minibuffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 12)
** Message: 08:32:26.197: Method name: window_set_title
** Message: 08:32:26.197: Method parameter(s): 1, Next - The world’s leading software development platform · GitHub - https://github.com/
** Message: 08:32:26.200: Method name: window_set_title
** Message: 08:32:26.201: Method parameter(s): 1, Next - The world’s leading software development platform · GitHub - https://github.com/
** Message: 08:32:26.843: RPC message: buffer_did_finish_navigation ('1', 'https://github.com/')
** Message: 08:32:26.847: Method name: window_active
** Message: 08:32:26.847: Method parameter(s): 1
** Message: 08:32:26.849: Method name: window_active
** Message: 08:32:26.849: Method parameter(s): 1
** Message: 08:32:26.853: Method name: minibuffer_evaluate_javascript
** Message: 08:32:26.853: Method parameter(s): window id 1, javascript (...)
** Message: 08:32:26.853: Method result(s): callback id 13
** Message: 08:32:26.854: RPC message: minibuffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 13)
** Message: 08:32:26.856: Method name: window_set_minibuffer_height
** Message: 08:32:26.856: Method parameter(s): window id 1, minibuffer height 25
** Message: 08:32:26.856: Method result(s): minibuffer preferred height 0
** Message: 08:32:26.864: Method name: window_active
** Message: 08:32:26.864: Method parameter(s): 1
** Message: 08:32:26.867: Method name: minibuffer_evaluate_javascript
** Message: 08:32:26.867: Method parameter(s): window id 1, javascript (...)
** Message: 08:32:26.867: Method result(s): callback id 14
** Message: 08:32:26.868: RPC message: minibuffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 14)
** Message: 08:32:26.870: Method name: window_active
** Message: 08:32:26.870: Method parameter(s): 1
** Message: 08:32:26.873: Method name: window_active
** Message: 08:32:26.873: Method parameter(s): 1
** Message: 08:32:26.877: Method name: window_active
** Message: 08:32:26.877: Method parameter(s): 1
** Message: 08:32:26.881: Method name: minibuffer_evaluate_javascript
** Message: 08:32:26.881: Method parameter(s): window id 1, javascript (...)
** Message: 08:32:26.881: Method result(s): callback id 15
** Message: 08:32:26.882: RPC message: minibuffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 15)
** Message: 08:32:26.884: Method name: window_set_minibuffer_height
** Message: 08:32:26.884: Method parameter(s): window id 1, minibuffer height 25
** Message: 08:32:26.884: Method result(s): minibuffer preferred height 0
** Message: 08:32:26.887: Method name: window_active
** Message: 08:32:26.887: Method parameter(s): 1
** Message: 08:32:26.890: Method name: minibuffer_evaluate_javascript
** Message: 08:32:26.890: Method parameter(s): window id 1, javascript (...)
** Message: 08:32:26.890: Method result(s): callback id 16
** Message: 08:32:26.891: RPC message: minibuffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 16)
** Message: 08:32:26.894: Method name: window_set_minibuffer_height
** Message: 08:32:26.894: Method parameter(s): window id 1, minibuffer height 25
** Message: 08:32:26.894: Method result(s): minibuffer preferred height 0
** Message: 08:32:26.897: Method name: window_active
** Message: 08:32:26.897: Method parameter(s): 1
** Message: 08:32:26.900: Method name: buffer_evaluate_javascript
** Message: 08:32:26.900: Method parameter(s): buffer id 1, javascript (...)
** Message: 08:32:26.900: Method result(s): callback id 8
** Message: 08:32:26.900: RPC message: buffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 8)
** Message: 08:32:26.904: Method name: window_active
** Message: 08:32:26.904: Method parameter(s): 1
** Message: 08:32:26.907: Method name: buffer_evaluate_javascript
** Message: 08:32:26.907: Method parameter(s): buffer id 1, javascript (...)
** Message: 08:32:26.907: Method result(s): callback id 9
** Message: 08:32:26.907: RPC message: buffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 9)
** Message: 08:32:26.910: Method name: window_active
** Message: 08:32:26.910: Method parameter(s): 1
** Message: 08:32:26.913: Method name: window_active
** Message: 08:32:26.913: Method parameter(s): 1
** Message: 08:32:26.916: Method name: minibuffer_evaluate_javascript
** Message: 08:32:26.916: Method parameter(s): window id 1, javascript (...)
** Message: 08:32:26.916: Method result(s): callback id 17
** Message: 08:32:26.917: RPC message: minibuffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 17)
** Message: 08:32:26.919: Method name: window_set_minibuffer_height
** Message: 08:32:26.919: Method parameter(s): window id 1, minibuffer height 25
** Message: 08:32:26.919: Method result(s): minibuffer preferred height 0
** Message: 08:32:26.922: Method name: window_active
** Message: 08:32:26.922: Method parameter(s): 1
** Message: 08:32:26.925: Method name: minibuffer_evaluate_javascript
** Message: 08:32:26.925: Method parameter(s): window id 1, javascript (...)
** Message: 08:32:26.925: Method result(s): callback id 18
** Message: 08:32:26.926: RPC message: minibuffer_javascript_call_back (buffer id, javascript, callback id) = (1, ..., 18)
```
Here's also a screenshot of window (top half is cut off since its all white anyway)
![next](https://user-images.githubusercontent.com/7377393/65259274-46044280-dab9-11e9-899d-393a059874eb.png)

Note also that I haven't yet created an `init.lisp` file. I didn't see anywhere that that was necessary to get it running, but maybe I missed something.
